module dut(input logic a, b, output logic z);
  always_comb (* full_case *) (* parallel_case *) begin
    z = a | b;
  end
endmodule
