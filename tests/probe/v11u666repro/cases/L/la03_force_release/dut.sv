module top(input logic [3:0] a, output logic [3:0] o);
  assign o = a;
  initial begin
    f1: force o = 4'd3;
    r1: release o;
  end
endmodule
