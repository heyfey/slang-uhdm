// an interface function with a packed enum array
interface ifc #(parameter int N = 4);
  typedef enum logic [1:0] { E0, E1 } e_t;
  function automatic e_t [N-1:0] f(e_t [N-1:0] in);
    e_t [N-1:0] r;
    r = in;
    return r;
  endfunction
endinterface
module dut (input logic [3:0][1:0] a, output logic [3:0][1:0] o);
  ifc #(4) i0 ();
  assign o = i0.f(a);
endmodule
