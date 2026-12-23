class Base;
  typedef struct {
    real r;
    bit [31:0] data;
  } T;
  task Tt(input T driver);
  endtask
endclass
module top;
endmodule
