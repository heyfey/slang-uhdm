typedef struct packed { logic a; logic b; } pr_t;
module sub(input logic a, output logic y);
  assign y = a;
endmodule
module dut(input pr_t s, input logic m [2], output logic [1:0] o, output logic [1:0] o2);
  parameter P = 1;
  if (P) begin
    for (genvar i = 0; i < 2; i++) begin : arr
      sub u(.a(m[i]), .y(o[i]));
      sub v(.a(s.a), .y(o2[i]));
    end
  end
endmodule
