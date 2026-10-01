---
icon: lucide/log-in
tags:

---

<script>
function activateTabFromUrlFragment() {
  // 1. Get the fragment from the URL (e.g., #tab2-h1)
  const fragment = window.location.hash;

  if (fragment) {
    // 2. Find the element with the matching ID
    // We remove the '#' from the fragment to get the pure ID
    const targetElement = document.getElementById(fragment.substring(1));

    if (targetElement) {
      // 3. Find the parent .tabbed-block of the target element
      const parentBlock = targetElement.closest(".tabbed-block");

      // 4. Find the main container for all tab content blocks
      const contentContainer = targetElement.closest(".tabbed-content");

      if (parentBlock && contentContainer) {
        // 5. Get all tab blocks to determine the index of our target
        const allBlocks = Array.from(
          contentContainer.querySelectorAll(".tabbed-block"),
        );
        const targetIndex = allBlocks.indexOf(parentBlock);

        // 6. Navigate up to the main component container
        const mainContainer = contentContainer.parentElement;

        if (mainContainer) {
          // 7. Find all the labels for the tabs within that container
          const allLabels = mainContainer.querySelectorAll(
            ".tabbed-labels label",
          );

          if (allLabels[targetIndex]) {
            // 8. First, activate the correct tab by clicking its label
            allLabels[targetIndex].click();

            // 9. Now that the element is visible, scroll it into view
            targetElement.scrollIntoView({
              behavior: "smooth", // Use a smooth scrolling animation
              block: "start", // Align the top of the element with the top of the visible area
            });
          }
        }
      }
    }
  }
}

document.addEventListener('DOMContentLoaded', activateTabFromUrlFragment);
</script>


# Xác thực tờ khai trên eTax Mobile

!!! Warning

    - Hệ thống chỉ hiển thị tờ khai chờ Xác thực trong chức năng “Tờ khai chờ xác thực” đối với các đối tượng sau đăng nhập theo hướng dẫn được mô tả tại bước 1:
        + Đại diện tổ chức (Kê khai trực tiếp tờ khai trên eTax Mobile hoặc TTHC)
        + Đại diện hộ kinh doanh (Kê khai trực tiếp tờ khai trên eTax Mobile hoặc TTHC)
        + Đại diện tổ chức (Kê khai tờ khai từ TVAN)
        + Nếu còn hạn Xác thực Sinh trắc học/Xác thực OTP, hệ thống hiển thị nút Sinh trắc học/Xác thực OTP và nút Hủy
        + Nếu quá hạn Xác thực Sinh trắc học/Xác thực OTP (quá 1 ngày làm việc kể từ ngày NSD nhận được email thông báo có hồ sơ cần Sinh trắc học/Xác thực OTP), hệ thống sẽ thực hiện gửi email thông báo quá hạn cho NSD thông qua email đăng ký trên tờ khai 01/ĐKTĐ-HĐĐT và gửi thông báo quá hạn cho hệ thống HĐĐT.

  
####**Bước 1**: Đăng nhập vào **ứng dụng eTax Mobile**

![Hình1](../../assets/images/tai-lieu/etax-mobile/etax-mobile-1.png "Hãy bấm vào để xem rõ hơn"){width="50%" align=center}

####**Bước 2**: Người sử dụng vào chức năng **Hóa đơn điện tử**

![Hình2](../../assets/images/tai-lieu/etax-mobile/etax-mobile-4.png "Hãy bấm vào để xem rõ hơn"){width="50%" align=center}

####**Bước 3**: Chọn chức năng **Tờ khai chờ xác thực**

![Hình3](../../assets/images/tai-lieu/etax-mobile/etax-mobile-36.png "Hãy bấm vào để xem rõ hơn"){width="50%" align=center}    
    
####**Bước 4**: Hệ thống hiển thị màn hình **tờ khai chờ xác thực**, người đại diện pháp luật nhấn nút **Sinh trắc học**.

![Hình4](../../assets/images/tai-lieu/etax-mobile/etax-mobile-7.png "Hãy bấm vào để xem rõ hơn"){width="50%" align=center}

####**Bước 5**: Ứng dụng sẽ điều hướng sang ứng dụng **VNeID** của Bộ công an.
        
![Hình5](../../assets/images/tai-lieu/etax-mobile/etax-mobile-3.png "Hãy bấm vào để xem rõ hơn"){width="50%" align=center}

Đại diện pháp luật thực hiện đăng nhập app VneID (đã định danh mức 2) và chọn “Xác nhận chia sẻ"

####**Bước 6**: Nhập passcode hợp lệ >>> Hệ thống hiển thị màn hình Chia sẻ thông tin thành công

![Hình6](../../assets/images/tai-lieu/etax-mobile/etax-mobile-10.png "Hãy bấm vào để xem rõ hơn"){width="50%"}

![Hình7](../../assets/images/tai-lieu/etax-mobile/etax-mobile-11.png "Hãy bấm vào để xem rõ hơn"){width="50%"}

####**Bước 7**: Đại diện pháp luật thực hiện các bước xác thực gương mặt theo hướng dẫn

![Hình8](../../assets/images/tai-lieu/etax-mobile/etax-mobile-12.png "Hãy bấm vào để xem rõ hơn"){width="50%"}

####**Bước 8**: Sau khi thực hiện Sinh trắc học thành công, hệ thống hiển thị màn hình Kết quả xác thực

![Hình9](../../assets/images/tai-lieu/etax-mobile/etax-mobile-35.png "Hãy bấm vào để xem rõ hơn"){width="50%"}

####**Bước 9**: Nhấn nút “Gửi tờ khai” để gửi tờ khai tới Cơ quan thuế.

![Hình10](../../assets/images/tai-lieu/etax-mobile/etax-mobile-28.png "Hãy bấm vào để xem rõ hơn"){width="50%"}




<div class="last-updated">Last updated on <strong>Oct, 2026</strong> by <strong>DATVT</strong></div>


    
    




