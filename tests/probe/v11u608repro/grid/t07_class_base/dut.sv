class base;
  typedef logic [3:0] w_t;
  w_t a;
endclass
class der extends base;
  typedef logic [7:0] w_t;
  w_t b;
endclass
module top;
  der d;
  initial begin d = new; d.b = 8'h1; d.a = 4'h2; end
endmodule
