module top (output logic [7:0] q);
  localparam real R = '1;
  localparam int I = $rtoi(R);
  localparam real R0 = 4'b1111;
  localparam int I0 = $rtoi(R0);
  logic [I:0] x;
  logic [I0:0] x0;
  assign q = 8'd0;
endmodule
