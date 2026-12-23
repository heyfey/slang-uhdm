package pk;
  function automatic int pick(int k);
    return 6;
  endfunction
endpackage
module top(output logic [7:0] o [2]);
  import pk::*;
  assign o[0] = pick(2);
  if (1) begin : g
    assign o[1] = pick(2);
  end
endmodule
