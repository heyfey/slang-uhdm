package up;
  class res #(type T=int);
  endclass
endpackage
typedef up::res#(int) first_t;
module top;
  up::res#(int) r;
endmodule
