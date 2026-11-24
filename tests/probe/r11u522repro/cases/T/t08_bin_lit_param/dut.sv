module top (output logic [15:0] z, output logic [3:0] y);
  localparam int unsigned K = 4'b1010;
  localparam logic [19:0] R = {21{1'b1}};
  assign z = K;
  assign y = R;
endmodule
