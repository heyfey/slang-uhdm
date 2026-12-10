module top(input logic k, output logic z);
  if (1) begin : blk
    function automatic logic f(input logic a);
      enum bit {LO, HI} p;
      p = a ? HI : LO;
      return p;
    endfunction
    assign z = f(k);
  end
endmodule
