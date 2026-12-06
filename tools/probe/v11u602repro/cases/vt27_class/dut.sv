module top(output logic o);
  class Cls;
    localparam bit [1:-1] P = 3'b101;
  endclass
  assign o = Cls::P[0];
endmodule
