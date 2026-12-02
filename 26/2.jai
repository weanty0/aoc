main :: () {
    args := get_command_line_arguments();
    src, ok := read_entire_file(args[1]);
    if !ok { print("[E] Failed to read file.\n"); return; }
}


#import "Basic";
#import "File";
#import "String";
