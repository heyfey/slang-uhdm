package pk;
  typedef struct packed { logic we; logic [3:0] addr; } req_t;
  typedef struct packed { logic ok; logic [3:0] data; } rsp_t;
  typedef struct packed { req_t r; logic last; } wrap_t;
endpackage
interface ch_if #(parameter type REQ = logic, parameter type RSP = logic, parameter int D = 1) (input logic clk);
  REQ req_payload;
  RSP rsp_payload;
  REQ hist [D];
  logic valid;
  modport src (output req_payload, output hist, output valid, input rsp_payload);
  modport dst (input req_payload, input hist, input valid, output rsp_payload);
endinterface
module drv (ch_if.src c, input logic [3:0] a);
  assign c.req_payload.we = a[0];
  assign c.req_payload.addr = a;
  assign c.valid = c.rsp_payload.ok;
endmodule
module rcv (ch_if.dst c, output logic [3:0] o);
  assign c.rsp_payload.ok = c.req_payload.we;
  assign c.rsp_payload.data = c.req_payload.addr;
  assign o = c.req_payload.addr ^ {3'b0, c.valid};
endmodule
module dut (input logic clk, input logic [3:0] a, output logic [3:0] o0, output logic [3:0] o1, output logic o2, output logic [3:0] o3);
  ch_if #(.REQ(pk::req_t), .RSP(pk::rsp_t)) dif (.clk(clk));
  ch_if #(.REQ(pk::req_t), .RSP(pk::rsp_t), .D(2)) eif (.clk(clk));
  ch_if #(.REQ(pk::wrap_t), .RSP(pk::rsp_t)) wif (.clk(clk));
  ch_if plain (.clk(clk));
  drv d0 (.c(dif.src), .a(a));
  rcv r0 (.c(dif.dst), .o(o0));
  drv d1 (.c(eif), .a(~a));
  rcv r1 (.c(eif), .o(o1));
  assign wif.req_payload.r.we = a[1];
  assign wif.req_payload.last = dif.req_payload.we & eif.rsp_payload.ok;
  assign o2 = wif.req_payload.r.we ^ plain.req_payload;
  for (genvar g = 0; g < 2; g++) begin : gl
    ch_if #(.REQ(pk::req_t), .RSP(pk::rsp_t)) gif (.clk(clk));
    assign gif.req_payload.addr = a + g;
  end
  assign o3 = gl[0].gif.req_payload.addr ^ gl[1].gif.req_payload.addr;
endmodule
