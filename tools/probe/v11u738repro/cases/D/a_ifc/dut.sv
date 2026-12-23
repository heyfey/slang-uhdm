interface ifc #(parameter int P = 1) ();
  typedef struct packed { logic [3:0] data; } fl_t;
  fl_t flit [3];
  logic [3:0] h [3];
  function automatic bit f(int v);
    return v == 1;
  endfunction
  for (genvar i = 0; i < 3; ++i) begin : g_debug
    localparam int FLIT_INDEX = (f(P)) ? i : 0;
    logic [3:0] hd;
    always_comb begin
      hd = 4'(flit[FLIT_INDEX].data);
    end
  end
endinterface
module dut (output logic o);
  ifc #(.P(1)) a ();
  ifc #(.P(0)) b ();
  assign o = 1'b0;
endmodule
