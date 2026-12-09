package com.pocket.demo

import android.os.Bundle
import androidx.activity.ComponentActivity
import androidx.activity.compose.setContent
import androidx.compose.foundation.background
import androidx.compose.foundation.layout.*
import androidx.compose.foundation.lazy.LazyColumn
import androidx.compose.foundation.lazy.items
import androidx.compose.foundation.shape.CircleShape
import androidx.compose.foundation.shape.RoundedCornerShape
import androidx.compose.material3.*
import androidx.compose.runtime.*
import androidx.compose.ui.Alignment
import androidx.compose.ui.Modifier
import androidx.compose.ui.graphics.Color
import androidx.compose.ui.text.font.FontWeight
import androidx.compose.ui.unit.dp
import androidx.compose.ui.unit.sp
import java.text.NumberFormat
import java.util.Locale

class MainActivity : ComponentActivity() {
    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)
        setContent { PocketTheme { PocketApp() } }
    }
}

private val PocketGreen = Color(0xFF087F5B)

data class DemoTransaction(val title: String, val subtitle: String, val amount: Double, val incoming: Boolean)

@Composable
fun PocketTheme(content: @Composable () -> Unit) {
    MaterialTheme(
        colorScheme = lightColorScheme(primary = PocketGreen, onPrimary = Color.White),
        content = content
    )
}

@Composable
fun PocketApp() {
    var balance by remember { mutableDoubleStateOf(2842.31) }
    var selectedTab by remember { mutableIntStateOf(0) }
    val transactions = remember {
        mutableStateListOf(
            DemoTransaction("Maya Chen", "Lunch · Today", 24.50, true),
            DemoTransaction("Coffee House", "Purchase · Today", 6.75, false),
            DemoTransaction("Alex Rivera", "Movie tickets · Yesterday", 32.00, false)
        )
    }

    Scaffold(
        bottomBar = {
            NavigationBar {
                listOf("Home", "Send", "Activity", "Profile").forEachIndexed { index, label ->
                    NavigationBarItem(selected = selectedTab == index, onClick = { selectedTab = index }, label = { Text(label) }, icon = {})
                }
            }
        }
    ) { padding ->
        Box(Modifier.padding(padding).fillMaxSize()) {
            when (selectedTab) {
                0 -> HomeScreen(balance, { selectedTab = 1 })
                1 -> SendScreen(onSent = { amount, name ->
                    balance -= amount
                    transactions.add(0, DemoTransaction(name, "Payment sent · Just now", amount, false))
                    selectedTab = 0
                })
                2 -> ActivityScreen(transactions)
                else -> ProfileScreen()
            }
        }
    }
}

@Composable
fun HomeScreen(balance: Double, onSend: () -> Unit) {
    val money = NumberFormat.getCurrencyInstance(Locale.US).format(balance)
    Column(Modifier.fillMaxSize().padding(20)) {
        Text("POCKET", fontWeight = FontWeight.Bold, color = PocketGreen)
        Spacer(Modifier.height(24))
        Text(money, fontSize = 48.sp, fontWeight = FontWeight.Bold)
        Text("Demo balance", color = Color.Gray)
        Spacer(Modifier.height(24))
        Button(onClick = onSend, modifier = Modifier.fillMaxWidth().height(56.dp), shape = RoundedCornerShape(16.dp)) { Text("Send demo money") }
        Spacer(Modifier.height(24))
        Text("Recent activity", fontSize = 20.sp, fontWeight = FontWeight.Bold)
    }
}

@Composable
fun SendScreen(onSent: (Double, String) -> Unit) {
    var amount by remember { mutableStateOf("") }
    var name by remember { mutableStateOf("Maya Chen") }
    Column(Modifier.fillMaxSize().padding(20), verticalArrangement = Arrangement.spacedBy(16.dp)) {
        Text("Send", fontSize = 32.sp, fontWeight = FontWeight.Bold)
        OutlinedTextField(name, { name = it }, label = { Text("Recipient") }, modifier = Modifier.fillMaxWidth())
        OutlinedTextField(amount, { amount = it }, label = { Text("Amount") }, modifier = Modifier.fillMaxWidth())
        Button(onClick = { amount.toDoubleOrNull()?.let { onSent(it, name) } }, modifier = Modifier.fillMaxWidth().height(56.dp)) { Text("Send demo payment") }
    }
}

@Composable
fun ActivityScreen(transactions: List<DemoTransaction>) {
    LazyColumn(Modifier.fillMaxSize().padding(20), verticalArrangement = Arrangement.spacedBy(12.dp)) {
        item { Text("Activity", fontSize = 32.sp, fontWeight = FontWeight.Bold) }
        items(transactions) { item ->
            Row(Modifier.fillMaxWidth(), verticalAlignment = Alignment.CenterVertically) {
                Box(Modifier.size(44.dp).background(if (item.incoming) PocketGreen.copy(alpha=.12f) else Color(0xFFEEEEEE), CircleShape))
                Spacer(Modifier.width(12.dp))
                Column(Modifier.weight(1f)) { Text(item.title, fontWeight = FontWeight.Bold); Text(item.subtitle, color = Color.Gray) }
                Text((if (item.incoming) "+" else "-") + NumberFormat.getCurrencyInstance(Locale.US).format(item.amount))
            }
        }
    }
}

@Composable
fun ProfileScreen() {
    Column(Modifier.fillMaxSize().padding(20)) {
        Text("Profile", fontSize = 32.sp, fontWeight = FontWeight.Bold)
        Spacer(Modifier.height(24.dp))
        Text("Demo account")
        Text("No real identity or banking data is collected", color = Color.Gray)
    }
}
