// shift_reg_4bit_tb.v - Testbench for 4-bit Shift Register

`timescale 1ns / 1ns

module shift_reg_4bit_tb;

// Testbench signals
reg clk;
reg rst_n;
reg mode;
reg [3:0] par_in;
wire [3:0] par_out;
wire ser_out;

// Instantiate the Unit Under Test (UUT)
shift_reg_4bit UUT (
    .clk(clk),
    .rst_n(rst_n),
    .mode(mode),
    .par_in(par_in),
    .par_out(par_out),
    .ser_out(ser_out)
);

// Clock generation
initial begin
    clk = 1'b0;
    forever #5 clk = ~clk; // Clock period = 10ns
end

// Waveform dumping for GTKWave
initial begin
    $dumpfile("shift_reg.vcd"); // Creates the Value Change Dump file
    $dumpvars(0, shift_reg_4bit_tb); // Dumps all signals in the module and below
    $monitor("Time=%0t | rst_n=%b | mode=%b | par_in=%b | par_out=%b | ser_out=%b", 
             $time, rst_n, mode, par_in, par_out, ser_out);
end

// Stimulus generation
initial begin
    // 1. Initial Reset
    rst_n = 1'b0;
    mode = 1'b0;
    par_in = 4'bxxxx;
    #10;
    rst_n = 1'b1; // Deassert Reset
    
    // 2. Test PIPO (Load Data: 1011)
    #10;
    mode = 1'b1; // PIPO mode
    par_in = 4'b1011;
    #10; // Data loads on next positive clock edge
    
    // 3. Test PISO (Shift Right)
    #10;
    mode = 1'b0; // PISO mode (Shift)
    par_in = 4'b0000; // Input doesn't matter in PISO mode
    
    // Shift 1: par_out should be 0101, ser_out should be 1 (original Q[0])
    #10; 
    
    // Shift 2: par_out should be 0010, ser_out should be 1 (original Q[1])
    #10; 

    // Shift 3: par_out should be 0001, ser_out should be 0 (original Q[2])
    #10; 

    // Shift 4: par_out should be 0000, ser_out should be 1 (original Q[3])
    #10; 
    
    // 4. Test PIPO (Load Data: 0101)
    #10;
    mode = 1'b1; // PIPO mode
    par_in = 4'b0101;
    #10;
    
    // 5. Test PISO
    #10;
    mode = 1'b0; // PISO mode (Shift)
    
    // Shift 1
    #10; 
    
    // Shift 2
    #10; 
    
    // Shift 3
    #10; 
    
    // Shift 4
    #10; 
    
    // End simulation
    #20 $finish;
end

endmodule