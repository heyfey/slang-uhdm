typedef logic [39:0] w_t;
typedef struct packed { logic [19:0] hi; logic [19:0] lo; } s_t;
module top(output w_t a, output s_t s, output int i, output longint l, output integer g,
           output bit [39:0] b, output logic signed [64:0] q);
  assign a = 'h80000000;
  assign s = 'h80000000;
  assign i = 'h80000000;
  assign l = 'h80000000;
  assign g = 'hFFFFFFFF;
  assign b = 'o20000000000;
  assign q = 'hC0000000;
endmodule
