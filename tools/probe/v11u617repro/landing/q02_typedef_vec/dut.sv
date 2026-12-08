module dut #(parameter int N = 3) (input logic [N-1:0] s, output logic o);
  typedef logic [N-1:0] v_t;
  v_t x;
  assign x = s;
  always_comb begin
    o = 1'b0;
    foreach (x[i]) o |= x[i];
  end
endmodule
