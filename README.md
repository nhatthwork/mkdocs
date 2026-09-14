# Hướng dẫn sử dụng M-Invoice — Knowledge Base

Repo này chứa nội dung tài liệu hướng dẫn sử dụng, build bằng [Zensical](https://zensical.org/) (config ở [`zensical.toml`](zensical.toml)).

## 1. Yêu cầu môi trường

- **Python 3.10+** đã cài sẵn ([python.org](https://www.python.org/downloads/))
- **Git**

> ⚠️ Không dùng chung `.venv` của người khác. Mỗi máy phải tự tạo venv riêng — venv chứa đường dẫn tuyệt đối tới Python trên máy đã tạo ra nó, dùng trên máy khác sẽ lỗi. Vì vậy `.venv/` và `site/` (build output) đã được đưa vào [`.gitignore`](.gitignore), **không commit lại 2 thư mục này**.

## 2. Clone & cài đặt lần đầu

```powershell
git clone https://github.com/nhatthwork/mkdocs.git
cd mkdocs

# Tạo virtual environment riêng cho máy bạn
python -m venv .venv

# Kích hoạt venv
.venv\Scripts\Activate.ps1        # PowerShell (Windows)
# hoặc: source .venv/Scripts/activate   # Git Bash

# Cài Zensical
pip install zensical
```

Nếu không muốn dùng venv, có thể cài `zensical` thẳng vào Python hệ thống (`pip install zensical`) rồi bỏ qua bước tạo/kích hoạt venv ở trên — chỉ cần nhớ mỗi máy tự cài lấy, không copy `.venv` qua lại.

## 3. Chạy thử ở local

```powershell
zensical serve -a localhost:8080
```

Mở trình duyệt vào **http://localhost:8080**. Sửa file trong `docs/` là trang tự động reload.

Các lệnh khác:

| Lệnh | Ý nghĩa |
|---|---|
| `zensical serve -a localhost:8080 -o` | Chạy dev server, tự mở trình duyệt |
| `zensical serve -a 0.0.0.0:8080` | Cho máy khác trong mạng LAN cùng xem |
| `zensical build` | Build ra HTML tĩnh vào thư mục `site/` (chỉ để xem thử, **không dùng để deploy** — xem mục CI/CD bên dưới) |

## 4. Cấu trúc thư mục cần biết

```
docs/                     ← toàn bộ nội dung tài liệu (Markdown/HTML)
  assets/stylesheets/     ← CSS tuỳ biến (custom.css, card.css, nav-parent.css, ...)
  assets/icons/, images/  ← ảnh, icon
overrides/                ← override template Zensical (main.html)
zensical.toml             ← cấu hình site + cấu trúc menu điều hướng (nav)
Dockerfile                ← build image để deploy (chạy trong CI/CD, không cần chạy tay)
.github/workflows/        ← pipeline CI/CD
```

**Thêm trang mới:**
1. Tạo file `.md` (hoặc `.html`) trong `docs/...`
2. Khai báo đường dẫn đó trong mục `[project.nav]` của `zensical.toml` để trang xuất hiện trên menu
3. `zensical serve` để xem thử trước khi commit

## 5. Quy trình push code

Repo build & deploy tự động qua GitHub Actions ([`.github/workflows/ci-cd.yml`](.github/workflows/ci-cd.yml)), **chỉ chạy khi push tag** dạng `vX.Y.Z`, không chạy khi push nhánh thường. Vì vậy push code lên `main` sẽ **không** tự deploy lên web.

### Push thay đổi nội dung/CSS bình thường

```powershell
git add .
git commit -m "mô tả ngắn gọn thay đổi"
git push origin main
```

> `.venv/` và `site/` đã bị `.gitignore` loại, `git add .` sẽ không đụng tới chúng. Nếu `git status` vẫn hiện 2 thư mục này, kiểm tra lại bạn có `.gitignore` mới nhất chưa (`git pull` lại).

### Khi muốn deploy lên server (build & release)

Chỉ cần đẩy tag mới, CI/CD sẽ tự build Docker image, push lên Docker Hub và deploy qua SSH:

```powershell
git tag v1.2.3
git push origin v1.2.3
```

Theo dõi kết quả build/deploy qua thông báo Telegram tự động (thành công ✅ / thất bại ❌ trong pipeline).

## 6. Lưu ý

- Không commit `.venv/`, `site/` — chúng đã trong `.gitignore`, CI/CD tự build lại `site/` bên trong Docker khi release, không phụ thuộc bản build local của bạn.
- Ảnh/icon nên tối ưu dung lượng trước khi thêm vào `docs/assets/images` — pipeline có bước tự chuyển `.png/.jpg` sang `.webp` khi build release, nhưng ảnh gốc quá nặng vẫn làm repo phình to.
