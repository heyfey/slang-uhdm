typedef struct packed {
  bit [4:0] en;
  bit [7:0] w;
} u_t;
module top #(parameter u_t W = '{en: 5'h01, w: 8'hC3}) (output logic [7:0] q);
  assign q = W.w;
endmodule
