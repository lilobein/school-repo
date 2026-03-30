import subprocess
import os
import sys
def test_app():
    cases = [
        ("1", "Learning to Linux\n"),
        ("2", "Learning to work with Network\n"),
        ("3", "Learning to Monitoring\n"),
        ("4", "Learning to extra Monitoring\n"),
        ("5", "Learning to Docker\n"),
        ("6", "Learning to CI/CD\n"),
        ("0", "Bad number!\n"),
        ("7", "Bad number!\n"),
        ("3 4", "Bad number of arguments!\n")
    ]
    bul = False
    os.chdir("code-samples/")
    for input_num, output in cases:
        if (input_num):
            command = ["./DO", input_num]
        else:
            command = ["./DO"]
        result = subprocess.run(command, capture_output=True, text=True)
        if result.stdout == output:
            bul = True
    return bul


if __name__ == "__main__":
    if (test_app() == False):
        print("Тесты завалены")
        sys.exit(1)
    else:
        result = subprocess.run(
            ["valgrind", "--leak-check=summary", "./DO", "1"],
            capture_output=True, text=True
        )
        if "no leaks are possible" not in result.stderr:
            print("Обнаружены утечки памяти")
            sys.exit(1)
        
        print("Тесты пройдены")
        sys.exit(0)

    



