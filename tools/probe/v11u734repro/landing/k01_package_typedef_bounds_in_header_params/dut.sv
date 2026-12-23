package pk;
  parameter int unsigned LW = 32;
  parameter int unsigned SW = 8;
  localparam int unsigned HW = LW / 2;
  typedef logic [LW-1:0] seed_t;
  typedef logic [SW-1:0][3:0] perm_t;
  typedef logic [HW:0] half_t;
  typedef logic [$clog2(LW)-1:0] idx_t;
  typedef logic [0:LW-1] asc_t;
  typedef seed_t seed2_t;
  typedef struct packed { logic [LW-1:0] a; logic b; } st_t;
  typedef enum logic [SW-1:0] { E0, E1 } en_t;
  parameter seed_t SeedDefault = 32'hac533bf4;
  parameter perm_t PermDefault = 32'h1234abcd;
endpackage
module ch import pk::*; #(
  parameter seed_t Seed = SeedDefault,
  parameter perm_t Perm = PermDefault,
  parameter half_t Half = '0,
  parameter idx_t Idx = '0,
  parameter asc_t Asc = '1,
  parameter seed2_t Seed2 = SeedDefault,
  parameter st_t St = '0,
  parameter en_t En = E1,
  parameter pk::seed_t SeedQ = pk::SeedDefault
) (output logic [31:0] o);
  localparam seed_t Body = Seed;
  seed_t v;
  assign v = Seed ^ Body ^ Seed2 ^ SeedQ ^ Asc ^ 32'(Perm) ^ 32'(Half) ^ 32'(Idx) ^ 32'(St) ^ 32'(En);
  assign o = v;
endmodule
module dut import pk::*; (output logic [31:0] a, b, c);
  ch u0 (.o(a));
  ch #(.Seed(32'h1), .Perm(PermDefault)) u1 (.o(b));
  if (1) begin : g
    ch #(.Seed(SeedDefault)) u2 (.o(c));
  end
endmodule
