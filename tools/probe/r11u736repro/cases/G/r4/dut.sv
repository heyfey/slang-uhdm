package p;
  parameter int BankW = 1;
  parameter int PageW = 3;
  parameter int NumSeeds = 2;
  typedef struct packed { logic [1:0] sel; logic [BankW+PageW-1:0] addr; } page_addr_t;
  parameter bit [BankW-1:0] SeedBank = 0;
  parameter bit [1:0] SeedInfoSel = 0;
  parameter bit [PageW-1:0] CreatorInfoPage = 1;
  parameter bit [PageW-1:0] OwnerInfoPage = 2;
  parameter bit [PageW-1:0] IsolatedInfoPage = 3;
  parameter page_addr_t SeedInfoPageSel [NumSeeds] = '{
    '{ sel: SeedInfoSel, addr: {SeedBank, CreatorInfoPage} },
    '{ sel: SeedInfoSel, addr: {SeedBank, OwnerInfoPage} }
  };
  parameter page_addr_t IsolatedPageSel = '{ sel: SeedInfoSel, addr: {SeedBank, IsolatedInfoPage} };
endpackage
module cfg import p::*; #(parameter logic [BankW-1:0] Bank = 0) (output logic q);
  assign q = IsolatedPageSel[0];
endmodule
module dut(output logic q);
  cfg u0(.q(q));
endmodule
