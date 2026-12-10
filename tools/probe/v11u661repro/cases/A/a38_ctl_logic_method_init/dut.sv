module top(input logic k, output logic [1:0] z);
  if (1) begin : blk
    typedef enum logic [1:0] {LO = 2'b00, HI = 2'b11} e_t;
    e_t p;
    logic [1:0] w = p.first();
    assign p = HI;
    assign z = w ^ {2{k}};
  end
endmodule
