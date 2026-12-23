interface types_if #(parameter int W = 8);
  typedef logic [W-1:0] data_t;
  typedef struct packed { data_t d; logic v; } pkt_t;
endinterface
interface user_if (types_if types);
  typedef types.pkt_t pkt_t;
  pkt_t p;
  logic ready;
  modport src (output p, input ready);
endinterface
interface sel_if #(parameter type DATA_TYPE = logic [3:0], parameter int ENTRIES = 2);
  function automatic DATA_TYPE mux(logic [ENTRIES-1:0] sel, DATA_TYPE [ENTRIES-1:0] data);
    DATA_TYPE [ENTRIES-1:0] masked;
    DATA_TYPE r;
    r = '0;
    for (int i = 0; i < ENTRIES; i++) begin
      masked[i] = sel[i] ? data[i] : '0;
      r = r | masked[i];
    end
    return r;
  endfunction
  function automatic DATA_TYPE [ENTRIES-1:0] demux(logic [ENTRIES-1:0] sel, DATA_TYPE data);
    DATA_TYPE [ENTRIES-1:0] out;
    for (int i = 0; i < ENTRIES; i++) out[i] = sel[i] ? data : '0;
    return out;
  endfunction
endinterface
module top (input logic [1:0] s, input logic [7:0] d, output logic [3:0] y, output logic [7:0] x);
  sel_if #(.DATA_TYPE(logic [3:0]), .ENTRIES(2)) u_sel ();
  assign y = u_sel.mux(s, d);
  assign x = u_sel.demux(s, d[3:0]);
endmodule
