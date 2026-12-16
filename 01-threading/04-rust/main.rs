use std::io;
use std::sync::{Arc, Mutex};
use std::thread;

fn main() {
    let mut line = String::new();
    io::stdin().read_line(&mut line).unwrap();
    let mut numbers = line.split_whitespace().map(|s| s.parse::<usize>().unwrap());
    let seats = Arc::new(Mutex::new(numbers.next().expect("Укажите лимит")));
    let mut workers = Vec::new();

    for (index, size) in numbers.enumerate() {
        assert!(size > 0);
        let available = Arc::clone(&seats);
        workers.push(thread::spawn(move || {
            let mut left = available.lock().unwrap();
            if *left >= size {
                *left -= size;
                Some((index + 1, size))
            } else {
                None
            }
        }));
    }
    for worker in workers {
        if let Some((id, size)) = worker.join().unwrap() {
            println!("Принята группа {}: {}", id, size);
        }
    }
    println!("Осталось мест: {}", seats.lock().unwrap());
}
