module leaf #(parameter int N = 2, parameter bit [N-1:0][3:0] INIT = init_f(N)) (output logic [N-1:0][3:0] o);
  function automatic bit [N-1:0][3:0] init_f(int n);
    bit [N-1:0][3:0] r;
    r = '0;
    return r;
  endfunction
  assign o = INIT;
endmodule
module dut (output logic [4:0][3:0] o);
  localparam int A = 3;
  leaf #(.N(A + 2)) u (.o(o));
endmodule
