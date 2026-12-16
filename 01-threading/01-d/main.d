import core.thread : Thread;
import std.algorithm : sort;
import std.array : split, array;
import std.conv : to;
import std.algorithm.iteration : map;
import std.stdio : readln, writeln;
import std.exception : enforce;

long[] readTimes() {
    return readln().split.map!(to!long).array;
}

size_t[long] histogram(long[] times) {
    size_t[long] counts;
    foreach (i, time; times) {
        if (i == 0) continue;
        auto gap = time - times[i - 1];
        counts[gap]++;
    }
    return counts;
}

void main() {
    auto input = [readTimes(), readTimes()];
    foreach (row; input) {
        foreach (i, t; row)
            enforce(t >= 0 && (i == 0 || t > row[i - 1]), "Invalid time");
    }
    size_t[long][2] results;
    auto first = new Thread({ results[0] = histogram(input[0]); });
    auto second = new Thread({ results[1] = histogram(input[1]); });
    first.start();
    second.start();
    first.join();
    second.join();

    foreach (i, counts; results) {
        writeln("Microphone ", i + 1);
        if (!counts.length) writeln("No pause");
        foreach (gap; counts.keys.sort)
            writeln(gap, " ms -> ", counts[gap]);
    }
}
