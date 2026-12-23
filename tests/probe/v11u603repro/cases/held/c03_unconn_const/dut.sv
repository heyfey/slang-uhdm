module sub(input logic a, input logic b, output logic y, output logic z);
  assign y = a & b;
  assign z = a;
endmodule
module dut(input logic x, output logic [1:0] o);
  parameter P = 1;
  if (P) begin
    for (genvar i = 0; i < 2; i++) begin : arr
      sub u(.a(x), .b(1'b1), .y(o[i]), .z());
    end
  end
endmodule
