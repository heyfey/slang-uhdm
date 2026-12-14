package p;
  typedef struct packed { logic acc; logic [7:0] ins; } resp_t;
  typedef struct packed { logic [7:0] instr; logic [7:0] mask; resp_t resp; } row_t;
  parameter row_t Tab [2] = '{'{instr: 8'hE0, mask: 8'hF3, resp: '{acc: 1'b1, ins: 8'h7B}},
                              '{instr: 8'hF0, mask: 8'hF3, resp: '{acc: 1'b0, ins: 8'h15}}};
  parameter int IntTab [3] = '{1, 2, 3};
endpackage
module leaf #(parameter type row_t = logic, parameter int Nb = 1, parameter row_t Tab [Nb] = {0}, parameter int IT [3] = '{0, 0, 0})
  (input logic [7:0] x, output logic [1:0] sel, output logic [7:0] m0, output logic [31:0] it);
  assign sel = {((Tab[1].mask & x) == Tab[1].instr), ((Tab[0].mask & x) == Tab[0].instr)};
  assign m0 = Tab[0].mask;
  assign it = IT[2];
endmodule
module mid import p::*; #(parameter type row_t = p::row_t, parameter int Nb = 2, parameter row_t Tab [Nb] = p::Tab, parameter int IT [3] = p::IntTab)
  (input logic [7:0] x, output logic [1:0] sel [4], output logic [7:0] m0 [4], output logic [31:0] it [4]);
  leaf #(.row_t(row_t), .Nb(Nb), .Tab(Tab), .IT(IT)) byname (.x(x), .sel(sel[0]), .m0(m0[0]), .it(it[0]));
  leaf #(.row_t(row_t), .Nb(Nb), .Tab(Tab), .IT(IT)) again (.x(x), .sel(sel[1]), .m0(m0[1]), .it(it[1]));
  leaf #(.row_t(row_t), .Nb(Nb), .Tab(Tab)) noit (.x(x), .sel(sel[2]), .m0(m0[2]), .it(it[2]));
  leaf #(.row_t(row_t), .Nb(Nb), .Tab(Tab), .IT(IT)) third (.x(x), .sel(sel[3]), .m0(m0[3]), .it(it[3]));
endmodule
module top (input logic [7:0] x, output logic [1:0] s0 [4], s1 [4], output logic [7:0] m0 [4], m1 [4], output logic [31:0] i0 [4], i1 [4]);
  mid a (.x(x), .sel(s0), .m0(m0), .it(i0));
  mid #(.IT('{7, 8, 9})) b (.x(x), .sel(s1), .m0(m1), .it(i1));
endmodule
