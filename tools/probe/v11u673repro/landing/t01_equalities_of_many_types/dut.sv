module top;
  typedef struct packed { logic a; logic b; } s_t;
  typedef struct packed { logic a; logic b; } s2_t;
  typedef enum logic [1:0] {A, B} e_t;
  int r;
  initial begin
    r = 0;
    if (type(logic [3:0]) == type(bit [3:0])) r = 1;
    if (type(logic signed [3:0]) == type(logic [3:0])) r = 2;
    if (type(s_t) == type(s2_t)) r = 3;
    if (type(s_t) == type(s_t)) r = 4;
    if (type(e_t) != type(logic [1:0])) r = 5;
    if (type(real) === type(shortreal)) r = 6;
    if (type(string) !== type(string)) r = 7;
    if (type(int) != type(integer)) r = 8;
    if (type(logic [3:0]) == type(logic [0:3])) r = 9;
  end
endmodule
