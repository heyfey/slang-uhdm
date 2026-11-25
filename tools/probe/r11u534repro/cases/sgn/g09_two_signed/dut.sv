module sub #(parameter signed [7:0] OFS = -8'sd3, parameter signed K = -2)
            (input logic signed [7:0] a, output logic signed [15:0] y);
  assign y  = a + OFS + K;
endmodule
module dut(input logic signed [7:0] a, output logic signed [15:0] y0, y1);
  sub              u0(.a(a), .y(y0));
  sub #(.OFS(-20)) u1(.a(a), .y(y1));
endmodule
