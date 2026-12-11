module top(output logic [3:0] o);
  logic [3:0] v;
  initial begin
    a1: assign v = 4'd1;
    d1: deassign v;
  end
  assign o = v;
endmodule
