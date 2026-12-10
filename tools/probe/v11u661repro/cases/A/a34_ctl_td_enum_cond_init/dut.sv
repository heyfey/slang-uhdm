module top(input logic k, output logic z);
  if (1) begin : blk
    typedef enum bit {LO, HI} e_t;
    e_t p = (1 > 0) ? HI : LO;
    assign z = p;
  end
endmodule
