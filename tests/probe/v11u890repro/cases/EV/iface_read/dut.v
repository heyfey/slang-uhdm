interface I();
  logic x;
endinterface
module top(output y);
  I i();
  assign y = i.x;
endmodule
