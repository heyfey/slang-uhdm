interface bus #(parameter N = 3) ();
  logic [7:0] v;
  function automatic logic [7:0] f(input logic [7:0] x);
    logic [7:0] m [N-1:0];
    m[0] = x;
    return m[0];
  endfunction
endinterface
module top(input logic [7:0] a, output logic [7:0] y);
  bus b();
  assign y = b.f(a);
endmodule
