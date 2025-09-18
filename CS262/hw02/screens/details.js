import React from 'react';
import { View, Text } from 'react-native';
import { globalStyles } from '../styles/global';

export default function DetailsScreen({ route }) {
    const player = route.params;

    return (
        <View style={globalStyles.container}>
            <Text>Name: {player.email}</Text>
            <Text>ID: {player.id}</Text>
            <Text>AKA: {player.name}</Text>
        </View>
    );
}
