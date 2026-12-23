package pk;
  function automatic int pick(int k);
    return 6;
  endfunction
endpackage
module top(output logic [7:0] o, output logic [7:0] p);
  import pk::*;
  assign o = pick(2);
  if (1) begin : g
    assign p = pick(2);
  end
endmodule
