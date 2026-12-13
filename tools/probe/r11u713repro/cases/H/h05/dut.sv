typedef logic [31:0] ele_t;
typedef ele_t [1:0] sh_t;
module top(input logic [63:0] r, output logic [63:0] o);
  sh_t a [2];
  function automatic logic [63:0] pick(input sh_t v [2]);
    return v[1];
  endfunction
  assign a[0] = r;
  assign a[1] = r;
  assign o = pick(a);
endmodule
