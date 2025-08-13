local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
if not vim.loop.fs_stat(lazypath) then
    vim.fn.system({
        "git",
        "clone",
        "--filter=blob:none",
        "https://github.com/folke/lazy.nvim.git",
        "--branch=stable", -- latest stable release
        lazypath,
    })
end
vim.opt.rtp:prepend(lazypath)
vim.deprecate = function() end

require("vim-options")
require("lazy").setup("plugins")
vim.api.nvim_create_autocmd("FileType", {
    pattern = "netrw",
    callback = function()
        vim.opt.relativenumber = true
    end,
})
vim.keymap.set("n", "-", "<CMD>Oil<CR>", { desc = "Open parent directory" })

-- Основные элементы Java (a) - импорты не нужны
vim.fn.setreg('a', [[
public class Main { 
  public static void main(String[] args) { 
    System.out.println("Hello, World!"); 
  } 
}
]])

-- Примитивные и объектные типы (s) - импорты не нужны
vim.fn.setreg('s', [[
int x = 10;
double d = 3.14;
boolean flag = true;
char c = 'A';
String s = "Java";
Integer boxed = 5;
]])

-- Циклы (d) - импорты не нужны
vim.fn.setreg('d', [[
for (int i = 0; i < 10; i++) {}
while (condition) {}
do {} while (condition);
for (String item : collection) {}
]])

-- Исключения (f) - базовые импорты уже есть в java.lang
vim.fn.setreg('f', [[
try {
  riskyCode();
} catch (Exception e) {
  e.printStackTrace();
} finally {
  cleanup();
}
]])

-- JVM и память (g) - теория, импорты не нужны
vim.fn.setreg('g', [[
// Heap: объекты
// Stack: примитивы, ссылки
// Метасфера: классы
// GC: Serial, Parallel, G1, ZGC
]])

-- Коллекции (h) - добавьте эти импорты:
-- import java.util.*;
-- import java.util.concurrent.*;
vim.fn.setreg('h', [[
List<String> list = new ArrayList<>();
Set<Integer> set = new HashSet<>();
Map<String, Integer> map = new HashMap<>();

// Потокобезопасные версии
List<String> syncList = Collections.synchronizedList(list);
ConcurrentHashMap<String, Integer> concurrentMap = new ConcurrentHashMap<>();
]])

-- Многопоточность (j) - добавьте эти импорты:
-- import java.util.concurrent.*;
-- import java.util.concurrent.atomic.*;
vim.fn.setreg('j', [[
// Создание потока
Thread thread = new Thread(() -> {
  System.out.println("Running in thread");
});
thread.start();

// Пул потоков
ExecutorService pool = Executors.newFixedThreadPool(4);
pool.submit(() -> System.out.println("Task"));

// Синхронизация
synchronized(lockObj) {
  // критическая секция
}

// Атомарные операции
AtomicInteger counter = new AtomicInteger(0);
counter.incrementAndGet();
]])

-- ООП (k) - импорты зависят от используемых интерфейсов
vim.fn.setreg('k', [[
class MyClass implements Serializable { // import java.io.Serializable;
  private String field;
  public void method() {}
}

// Абстрактный класс
abstract class Animal {
  abstract void makeSound();
}
]])

-- Stream API (l) - добавьте эти импорты:
-- import java.util.*;
-- import java.util.stream.*;
vim.fn.setreg('l', [[
List<String> filtered = Arrays.asList("a", "bb", "ccc")
    .stream()
    .filter(s -> s.length() > 1)
    .map(String::toUpperCase)
    .collect(Collectors.toList());
]])

-- Лямбды (p) - добавьте эти импорты:
-- import java.util.function.*;
vim.fn.setreg('p', [[
// Функциональные интерфейсы
Function<Integer, Integer> square = x -> x * x;
Consumer<String> printer = System.out::println;
Supplier<LocalDate> dateSupplier = LocalDate::now; // import java.time.LocalDate;

// Использование
List.of(1, 2, 3).forEach(x -> System.out.println(x));
]])

vim.fn.setreg('o', [[
import java.util.Scanner;

public class Main {
    public static void main(String[] args) {
        Scanner scanner = new Scanner(System.in);
        String A = scanner.nextLine();
        String B = scanner.nextLine();
        
        int result = minDeletionsToFormSubsequence(A, B);
        System.out.println(result);
    }
    
    public static int minDeletionsToFormSubsequence(String A, String B) {
        int indexB = 0;
        int lenA = A.length();
        int lenB = B.length();
        
        for (int i = 0; i < lenA && indexB < lenB; i++) {
            if (A.charAt(i) == B.charAt(indexB)) {
                indexB++;
            }
        }
        
        if (indexB == lenB) {
            return lenA - lenB; 
        } else {
            return -1; 
        }
    }
}
]])

vim.fn.setreg('i', [[
import java.io.*;
import java.util.*;

public class Main {
    public static void main(String[] args) throws IOException {
        BufferedReader br = new BufferedReader(new InputStreamReader(System.in));
        int n = Integer.parseInt(br.readLine());
        int[] a = Arrays.stream(br.readLine().split(" ")).mapToInt(Integer::parseInt).toArray();
        
        int[] leftSmaller = new int[n];
        int[] rightLarger = new int[n];
        Arrays.fill(leftSmaller, -1);
        Arrays.fill(rightLarger, -1);
        
        Deque<Integer> stack = new ArrayDeque<>();
        
        for (int i = 0; i < n; i++) {
            while (!stack.isEmpty() && a[stack.peek()] >= a[i]) {
                stack.pop();
            }
            if (!stack.isEmpty()) {
                leftSmaller[i] = stack.peek();
            }
            stack.push(i);
        }
        
        stack.clear();
        
        // Find nearest larger to the right
        for (int i = n - 1; i >= 0; i--) {
            while (!stack.isEmpty() && a[stack.peek()] <= a[i]) {
                stack.pop();
            }
            if (!stack.isEmpty()) {
                rightLarger[i] = stack.peek();
            }
            stack.push(i);
        }
        
        for (int i = 0; i < n; i++) {
            String left = (leftSmaller[i] != -1) ? String.valueOf(leftSmaller[i]) : "-";
            String right = (rightLarger[i] != -1) ? String.valueOf(rightLarger[i]) : "-";
            System.out.println(left + " " + right);
        }
    }
}
]])

vim.fn.setreg("u", [[
import java.util.*;

public class Main {
    public static void main(String[] args) {
        Scanner sc = new Scanner(System.in);
        int n = sc.nextInt();
        int[] arr = new int[n];
        for (int i = 0; i < n; i++) {
            arr[i] = sc.nextInt();
        }
        
        // Твой алгоритм здесь
        int result = solve(arr);
        
        System.out.println(result);
    }
    
    static int solve(int[] arr) {
        // Логика решения
        return 0;
    }
}
]])
