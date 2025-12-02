document.addEventListener("DOMContentLoaded", function () {

    // 1. XỬ LÝ MENU MOBILE (NÚT 3 GẠCH)
    const menuBtn = document.getElementById('mobile-menu-btn');
    const mainMenu = document.getElementById('main-menu');

    // Kiểm tra nếu tồn tại nút menu thì mới bắt sự kiện
    if (menuBtn && mainMenu) {
        menuBtn.addEventListener('click', function () {
            // Thêm/Bỏ class 'active' để hiện/ẩn menu dọc
            mainMenu.classList.toggle('active');
        });
    }

    // 2. XỬ LÝ MŨI TÊN MENU CON (MOBILE ONLY)
    const toggles = document.querySelectorAll('.submenu-toggle');

    toggles.forEach(btn => {
        btn.addEventListener('click', function (e) {
            e.preventDefault();  // Chặn không cho chạy vào link thẻ a
            e.stopPropagation(); // Chặn không cho sự kiện lan ra ngoài

            // Tìm thẻ li cha gần nhất và toggle class 'open' để hiện menu con
            const parentLi = this.closest('li');
            if (parentLi) {
                parentLi.classList.toggle('open');
            }
        });
    });

    // 3. XỬ LÝ NÚT XEM THÊM (AJAX LOAD MORE)
    // Offset = 11 vì ban đầu PHP đã load 1 tin to + 5 tin phụ + 5 tin list = 11 bài
    let offset = 11;

    const btnLoadMore = document.getElementById('btn-load-more');
    const spinner = document.getElementById('spinner');
    const newsList = document.getElementById('news-list');

    if (btnLoadMore) {
        btnLoadMore.addEventListener('click', function () {
            // 1. Hiển thị loading, ẩn nút bấm tạm thời
            spinner.classList.remove('hidden');
            btnLoadMore.style.display = 'none';

            // 2. Gọi file PHP (Lưu ý tên file là load_more.php)
            fetch(`load_more.php?offset=${offset}`)
                .then(response => response.json())
                .then(data => {
                    // 3. Tải xong thì ẩn loading đi
                    spinner.classList.add('hidden');

                    if (data.length > 0) {
                        let html = '';
                        // 4. Duyệt qua dữ liệu trả về và tạo HTML
                        data.forEach(item => {
                            // Xử lý link danh mục (nếu API trả về cat_id)
                            let catLink = item.cat_id ? `category.php?id=${item.cat_id}` : '#';

                            html += `
                                <article class="stream-item">
                                    <div class="thumb">
                                        <a href="detail.php?id=${item.id}">
                                            <img src="${item.image}" alt="${item.title}">
                                        </a>
                                    </div>
                                    <div class="info">
                                        <h3><a href="detail.php?id=${item.id}">${item.title}</a></h3>
                                        <div class="meta">
                                            <a href="${catLink}" class="cat">${item.cat_name}</a>
                                            <span class="time">${item.time_ago}</span>
                                        </div>
                                        <p class="desc">${item.summary}</p>
                                    </div>
                                </article>
                            `;
                        });

                        // 5. Chèn HTML mới vào cuối danh sách hiện tại
                        newsList.insertAdjacentHTML('beforeend', html);

                        // 6. Tăng offset lên 10 cho lần bấm sau
                        offset += 10;
                        btnLoadMore.style.display = 'inline-block';
                    } else {
                        // 7. Nếu hết dữ liệu thì khóa nút, đổi chữ
                        btnLoadMore.innerHTML = "Đã hiển thị hết tin";
                        btnLoadMore.style.display = 'inline-block';
                        btnLoadMore.disabled = true;
                        btnLoadMore.style.borderColor = "#ccc";
                        btnLoadMore.style.color = "#ccc";
                        btnLoadMore.style.background = "#fff";
                    }
                })
                .catch(error => {
                    console.error('Error:', error);
                    spinner.classList.add('hidden');
                    btnLoadMore.style.display = 'inline-block';
                    alert("Có lỗi kết nối, vui lòng thử lại sau!");
                });
        });
    }
});