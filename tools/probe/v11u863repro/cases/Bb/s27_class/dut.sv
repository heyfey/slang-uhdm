module mB_bc (output logic [7:0] o);
  parameter P = 3'b101;
  class C;
    logic [P:0] m;
  endclass
  assign o = 8'd0;
endmodule
