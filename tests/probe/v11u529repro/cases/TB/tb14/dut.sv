interface tif;
  typedef logic [3:0] q_t [2];
  logic [3:0] r;
  function automatic logic [3:0] f(input logic s);
    q_t q;
    q[0] = 4'd6; q[1] = 4'd9;
    return q[s];
  endfunction
endinterface
module top(input logic s, output logic [3:0] o);
  tif i();
  assign o = i.f(s);
endmodule
