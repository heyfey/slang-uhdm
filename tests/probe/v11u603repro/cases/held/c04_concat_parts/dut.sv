module sub(input logic [3:0] a, output logic [3:0] y);
  assign y = ~a;
endmodule
module dut(input logic [7:0] x, input logic [1:0] s, output logic [7:0] o);
  parameter P = 1;
  if (P) begin
    for (genvar i = 0; i < 2; i++) begin : arr
      logic [3:0] w;
      sub u1(.a({x[1:0], s}), .y(w));
      sub u2(.a(x[i*4 +: 4]), .y());
      sub u3(.a(w), .y(o[i*4 +: 4]));
    end
  end
endmodule
