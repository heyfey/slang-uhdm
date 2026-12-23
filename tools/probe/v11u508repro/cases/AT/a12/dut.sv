package p;
  localparam int a = 5;
  localparam int b = a * 2;
  class K;
    typedef enum logic [b-1:0] { e0, e1 } e_t;
    e_t v;
  endclass
endpackage
module top; endmodule
