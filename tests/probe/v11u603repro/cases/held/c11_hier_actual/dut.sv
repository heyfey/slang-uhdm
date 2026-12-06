module sub(input logic a, output logic y);
  assign y = a;
endmodule
module dut(input logic x, output logic [1:0] o);
  parameter P = 1;
  if (P) begin
    for (genvar i = 0; i < 2; i++) begin : arr
      logic t;
      assign t = x;
      sub u(.a(arr[0].t), .y(o[i]));
    end
  end
endmodule
