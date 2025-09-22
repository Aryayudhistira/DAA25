# =========================
# LATIHAN ALGORITMA SORTING & SEARCHING
# =========================

# 1. Bubble Sort
def bubble_sort(arr):
    n = len(arr)
    for i in range(n):
        for j in range(0, n - i - 1):
            if arr[j] > arr[j + 1]:
                arr[j], arr[j + 1] = arr[j + 1], arr[j]
    return arr

# 2. Insertion Sort
def insertion_sort(arr):
    for i in range(1, len(arr)):
        key = arr[i]
        j = i - 1
        while j >= 0 and key < arr[j]:
            arr[j + 1] = arr[j]
            j -= 1
        arr[j + 1] = key
    return arr

# 3. Selection Sort
def selection_sort(arr):
    for i in range(len(arr)):
        min_idx = i
        for j in range(i + 1, len(arr)):
            if arr[j] < arr[min_idx]:
                min_idx = j
        arr[i], arr[min_idx] = arr[min_idx], arr[i]
    return arr

# 4. Linear Search
def linear_search(arr, target):
    for i in range(len(arr)):
        if arr[i] == target:
            return f"Karakter '{target}' ditemukan pada indeks {i}"
    return f"Karakter '{target}' tidak ditemukan"

# 5. Binary Search (data harus terurut)
def binary_search(arr, target):
    arr_sorted = sorted(arr)
    low, high = 0, len(arr_sorted) - 1
    while low <= high:
        mid = (low + high) // 2
        if arr_sorted[mid] == target:
            return f"Karakter '{target}' ditemukan pada indeks {mid} (setelah diurutkan)"
        elif arr_sorted[mid] < target:
            low = mid + 1
        else:
            high = mid - 1
    return f"Karakter '{target}' tidak ditemukan"

# 6. Interpolation Search (data harus terurut)
def interpolation_search(arr, target):
    arr_sorted = sorted(arr)
    low, high = 0, len(arr_sorted) - 1
    while low <= high and target >= arr_sorted[low] and target <= arr_sorted[high]:
        if low == high:
            if arr_sorted[low] == target:
                return f"Karakter '{target}' ditemukan pada indeks {low} (setelah diurutkan)"
            return f"Karakter '{target}' tidak ditemukan"
        pos = low + int(((float(high - low) / (ord(arr_sorted[high]) - ord(arr_sorted[low]))) * (ord(target) - ord(arr_sorted[low]))))
        if arr_sorted[pos] == target:
            return f"Karakter '{target}' ditemukan pada indeks {pos} (setelah diurutkan)"
        if arr_sorted[pos] < target:
            low = pos + 1
        else:
            high = pos - 1
    return f"Karakter '{target}' tidak ditemukan"

# =========================
# TESTING SEMUA FUNGSI
# =========================

if _name_ == "_main_":
    print("=== Bubble Sort ===")
    data = [100, 20, 60, 90, 40, 30, 10]
    print("Sebelum:", data)
    print("Sesudah:", bubble_sort(data.copy()))

    print("\n=== Insertion Sort ===")
    data = [89, 12, 57, 16, 25, 11, 75]
    print("Sebelum:", data)
    print("Sesudah:", insertion_sort(data.copy()))

    print("\n=== Selection Sort ===")
    data = [89, 12, 57, 16, 25]
    print("Sebelum:", data)
    print("Sesudah:", selection_sort(data.copy()))

    print("\n=== Linear Search ===")
    data = ['y', 'u', 'i', 'w', 'o', 'a', 'q', 'u', 'j', 'p']
    print(linear_search(data, 'a'))

    print("\n=== Binary Search ===")
    print(binary_search(data, 'a'))

    print("\n=== Interpolation Search ===")
    print(interpolation_search(data, 'u'))
