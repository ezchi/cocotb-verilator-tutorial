// rtl/top.sv
// `include "types_pkg.sv"
// `include "simple_if.sv"

module top(
    input  logic        clk_fast,
    input  logic        clk_slow,
    input  logic        rst_n,
    // simple_if           bus_if,
    output logic [7:0]  sum
);
    import types_pkg::*;
    always_ff @(posedge clk_fast or negedge rst_n)
        if (!rst_n) sum <= 0;
        // else if (bus_if.valid)
        //     sum <= bus_if.data.a + bus_if.data.b;
endmodule

// module top (
// 	// Declare some signals so we can see how I/O works
// 	input              clk,
// 	input              reset_l,

// 	output logic [1:0]  out_small,
// 	output logic [39:0] out_quad,
// 	output logic [69:0] out_wide,
// 	input [1:0]        in_small,
// 	input [39:0]       in_quad,
// 	input [69:0]       in_wide
// );

// 	// Connect up the outputs, using some trivial logic
// 	assign out_small = ~reset_l ? '0 : (in_small + 2'b1);
// 	assign out_quad  = ~reset_l ? '0 : (in_quad + 40'b1);
// 	assign out_wide  = ~reset_l ? '0 : (in_wide + 70'b1);

// 	// And an example sub module. The submodule will print stuff.
// 	sub sub (
//         .clk                        (clk),
//         .reset_l                    (reset_l)
// 	);

// 	// Print some stuff as an example
// 	initial begin
// 		if ($test$plusargs("trace") != 0) begin
// 			$display("[%0t] Tracing to logs/vlt_dump.vcd...\n", $time);
// 			$dumpfile("logs/vlt_dump.vcd");
// 			$dumpvars();
// 		end
// 		$display("[%0t] Model running...\n", $time);
// 	end

// endmodule
