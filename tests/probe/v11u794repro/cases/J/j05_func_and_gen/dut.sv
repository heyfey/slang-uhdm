interface bif;
  logic clk;
endinterface
interface hold;
  bif b();
  logic [1:0] v;
  function automatic logic get();
    return v[0];
  endfunction
  if (1) begin : g
    bif c();
  end
endinterface
module top;
  hold h();
endmodule
