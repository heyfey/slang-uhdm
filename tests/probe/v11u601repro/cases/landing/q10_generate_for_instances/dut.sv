module leaf #(parameter int N = 2) (output logic [N-1:0][3:0] o);
  function automatic bit [N-1:0][3:0] z_f(int n);
    bit [N-1:0][3:0] r;
    r = '0;
    return r;
  endfunction
  localparam bit [N-1:0][3:0] M = z_f(N);
  assign o = M;
endmodule
module dut (output logic [3:0] o);
  for (genvar i = 0; i < 2; i++) begin : g
    logic [i+1:0][3:0] w;
    leaf #(.N(i + 2)) u (.o(w));
  end
  assign o = g[0].w[0];
endmodule
