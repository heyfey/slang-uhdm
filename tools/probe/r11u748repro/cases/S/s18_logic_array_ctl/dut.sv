package p;
  parameter logic [2:0][7:0] Arr = '{8'd6, 8'd2, 8'd1};
endpackage
module c #(parameter logic [7:0] W = 8'd0) (output logic [7:0] q);
  assign q = W;
endmodule
module dut import p::*; (output logic [7:0] q);
  c #(.W(Arr[1])) u (.q);
endmodule
