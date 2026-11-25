interface ta; logic [3:0] q; endinterface
interface fi(ta t);
  logic [3:0] d;
  function automatic logic [3:0] rd(); return t.q; endfunction
  always_comb d = rd();
endinterface
module top; endmodule
