module dut #(parameter int N = 3) (input logic [N-1:0] s, output logic o, o2);
  logic [N-1:0] x;
  assign x = s;
  function automatic logic red(input logic [3:0] x);
    logic r; r = 1'b0;
    foreach (x[i]) r |= x[i];
    return r;
  endfunction
  always_comb begin
    o = red(4'(s));
    o2 = 1'b0;
    foreach (x[i]) o2 ^= x[i];
  end
endmodule
