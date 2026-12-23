package pk;
  typedef struct packed { logic [11:0] req; } req_t;
  typedef struct packed { logic [0:0] rsp; } rsp_t;
  parameter req_t REQ = '0;
  parameter rsp_t RSP = '0;
endpackage
module ram import pk::*; (input req_t i, output rsp_t o);
  assign o = RSP;
endmodule
module adv (input pk::req_t i, output pk::rsp_t o);
  ram u(.i(i), .o(o));
endmodule
module top (input pk::req_t i, output pk::rsp_t o);
  if (0) begin : g
    adv u(.i(i), .o(o));
  end else begin : h
    assign o = '0;
  end
endmodule
