module top(output logic [7:0] o);
  enum logic [7:0] {O0 = 8'o17, O1 = 8'd200} ov;
  assign ov = O0;
  assign o = ov;
endmodule
