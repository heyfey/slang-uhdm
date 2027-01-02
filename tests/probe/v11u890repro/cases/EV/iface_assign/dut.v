interface I();
  logic x;
  assign x = 1'b0;
endinterface
module top();
  I i();
endmodule
