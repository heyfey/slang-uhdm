module top #(parameter bit EN = 0) (input logic k, output logic z);
  if (EN) begin : on
    enum bit {LO, HI} p;
    assign p = k ? HI : LO;
    assign z = p;
  end else begin : off
    enum bit {OFF0, OFF1} q;
    assign q = k ? OFF1 : OFF0;
    assign z = q;
  end
endmodule
