typedef struct packed { logic [5:0] lo; logic [5:0] hi; } pr_t;
typedef struct packed { logic [1:0] tag; pr_t [3:0] ent; } bk_t;

interface ifc;
  bk_t x;
  logic [1:0][5:0] y;
  for (genvar d = 2; d <= 3; d++) begin : gl
    assign y[d-2] = x.ent[d-2].lo[5:0];
  end
endinterface
module dut (input bk_t xi, output logic [1:0][5:0] yo);
  ifc i ();
  assign i.x = xi;
  assign yo = i.y;
endmodule
